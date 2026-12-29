#!/usr/bin/env bash
set -euo pipefail

if ! command -v node >/dev/null 2>&1; then
  echo "[Error] Node.js 18+ is required: https://nodejs.org/"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="${SCRIPT_DIR}/usage-dashboard"
DST="${HOME}/.gemini/config/plugins/usage-dashboard"

mkdir -p "${HOME}/.gemini/config/plugins"
rm -rf "${DST}"
cp -R "${SRC}" "${DST}"

echo "[Done] Installed to ${DST}"
echo "Restart Antigravity and open '使用统计' from the left sidebar."
