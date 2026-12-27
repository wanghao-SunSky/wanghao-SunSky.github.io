#!/usr/bin/env bash
set -euo pipefail

DEPLOY_HOST="${DEPLOY_HOST:-hk-jxl}"
DEPLOY_DIR="${DEPLOY_DIR:-/srv/wanghao-blog/dist}"

npm run build
chmod -R a+rX dist/

rsync -az --delete dist/ "${DEPLOY_HOST}:${DEPLOY_DIR}/"
echo "Synced dist/ to ${DEPLOY_HOST}:${DEPLOY_DIR}/"
ssh "${DEPLOY_HOST}" "ls -1 ${DEPLOY_DIR}/posts | wc -l | xargs -I{} echo 'Remote posts count: {}'"
