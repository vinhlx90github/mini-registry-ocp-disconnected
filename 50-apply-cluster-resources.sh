#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

CRDIR="${WORKDIR}/working-dir/cluster-resources"
[[ -d "${CRDIR}" ]] || { echo "Không thấy ${CRDIR}. Hãy chạy d2m trước."; exit 1; }

oc apply -f "${CRDIR}"

echo "Đã apply IDMS/ITMS/CatalogSource. Khuyến nghị disable OperatorHub mặc định."
