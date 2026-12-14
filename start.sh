#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"

run_timed() {
  /usr/bin/time -p "$@"
}

run_timed npm ci --no-audit --no-fund
run_timed mkdir -p "$PROJECT_DIR/dist"
run_timed cp "$PROJECT_DIR/index.html" "$PROJECT_DIR/dist/index.html"
run_timed node -e 'const fs=require("node:fs"); const p="/home/runner/work/_temp/omgithub-web/deployment-output.json"; fs.mkdirSync(require("node:path").dirname(p),{recursive:true}); fs.writeFileSync(p,JSON.stringify({project:process.env.PROJECT_DIR,directory:process.env.BUILT_DIR})+"\n")' \
  PROJECT_DIR="$PROJECT_DIR" BUILT_DIR="$PROJECT_DIR/dist"

export PORT
run_timed python3 -m http.server "$PORT" --bind 0.0.0.0 --directory "$PROJECT_DIR/dist"
