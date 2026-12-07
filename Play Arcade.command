#!/bin/bash
# Temporary local server for Guys without dates club (so Cable TV YouTube embeds work locally)
cd "$(dirname "$0")" || exit 1

PORT=8000
while lsof -iTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; do
  PORT=$((PORT + 1))
done

echo "============================================================"
echo "  Guys without dates club running at http://localhost:$PORT"
echo "  Close this window (or press Ctrl+C) to stop."
echo "============================================================"

(sleep 0.6 && open "http://localhost:$PORT/") &
python3 -m http.server "$PORT" --bind 127.0.0.1
