#!/bin/zsh -l
set -eu
cd "${0:A:h}"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

# 只装构建需要的依赖，test 用的 playwright 不在发布链路上。
if [[ ! -d node_modules/three || ! -d node_modules/esbuild ]]; then
  npm install --no-audit --no-fund --omit=dev
  npm install --no-save --no-audit --no-fund 'esbuild@^0.28.2'
fi

node build.mjs

if [[ "${1:-}" == "local" ]]; then
  python3 ../zsq-memory-3d/tools/yard_publish.py yard.json --local
else
  python3 ../zsq-memory-3d/tools/yard_publish.py yard.json
fi
