#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"
if command -v python3 >/dev/null 2>&1; then
  PORT=$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1]); s.close()')
  echo "Starting WebEditor Studio at http://127.0.0.1:$PORT/WebEditor-Studio.html"
  (sleep 1 && (xdg-open "http://127.0.0.1:$PORT/WebEditor-Studio.html" 2>/dev/null || open "http://127.0.0.1:$PORT/WebEditor-Studio.html" 2>/dev/null || true)) &
  python3 -m http.server "$PORT" --bind 127.0.0.1
else
  xdg-open "$DIR/WebEditor-Studio.html" 2>/dev/null || open "$DIR/WebEditor-Studio.html"
fi
