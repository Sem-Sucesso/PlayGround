#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
OPENCODE_WEB_DIR="${OPENCODE_WEB_DIR:-/home/runner/work/_temp/omgithub-web}"

run_timed() {
  /usr/bin/time -p "$@"
}

run_timed npm ci --no-audit --no-fund
run_timed mkdir -p "$PROJECT_DIR/dist" "$OPENCODE_WEB_DIR"
if [[ ! -f "$PROJECT_DIR/dist/index.html" || "$PROJECT_DIR/index.html" -nt "$PROJECT_DIR/dist/index.html" ]]; then
  run_timed cp "$PROJECT_DIR/index.html" "$PROJECT_DIR/dist/index.html"
fi
run_timed env PROJECT_DIR="$PROJECT_DIR" BUILT_DIR="$PROJECT_DIR/dist" OUTPUT_FILE="$OPENCODE_WEB_DIR/deployment-output.json" node -e 'const fs=require("node:fs");const path=require("node:path");const output={project:process.env.PROJECT_DIR,directory:process.env.BUILT_DIR};if(!path.isAbsolute(output.directory)||!output.directory.startsWith(output.project+path.sep))throw new Error("Built static directory must be inside the project");fs.writeFileSync(process.env.OUTPUT_FILE,JSON.stringify(output)+"\n")'

export PORT
run_timed python3 -m http.server "$PORT" --bind 0.0.0.0 --directory "$PROJECT_DIR/dist"
