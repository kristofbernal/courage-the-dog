#!/bin/bash
set -euo pipefail

# Only run in remote/web environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install htmlhint for HTML linting
npm install -g htmlhint

# Start preview server if not already running
cd "$CLAUDE_PROJECT_DIR"
if ! lsof -i :8080 &>/dev/null; then
  python3 -m http.server 8080 &>/tmp/preview-server.log &
  echo "Preview server started at http://localhost:8080"
else
  echo "Preview server already running at http://localhost:8080"
fi
