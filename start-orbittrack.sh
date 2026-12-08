#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
if ! command -v node >/dev/null 2>&1; then echo "Instala Node.js 18 o posterior." >&2; exit 1; fi
npm --prefix backend/node-api install
( sleep 2; if command -v xdg-open >/dev/null 2>&1; then xdg-open http://localhost:3001 >/dev/null 2>&1 || true; elif command -v open >/dev/null 2>&1; then open http://localhost:3001 >/dev/null 2>&1 || true; fi ) &
exec npm --prefix backend/node-api start
