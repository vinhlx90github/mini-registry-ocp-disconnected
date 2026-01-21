#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

# Yêu cầu: máy có Internet + oc + oc-mirror
oc version >/dev/null || { echo "Thiếu oc"; exit 1; }
oc mirror --help >/dev/null || { echo "Thiếu oc-mirror"; exit 1; }

oc mirror --config ./imageset-config.yaml file://${WORKDIR} --v2

echo "M2D hoàn tất. TAR và cluster-resources nằm trong ${WORKDIR}"
