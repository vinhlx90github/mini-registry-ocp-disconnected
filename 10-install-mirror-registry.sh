#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

# Yêu cầu: đã tải mirror-registry.tar.gz từ Red Hat Console Downloads
if [[ ! -f mirror-registry.tar.gz ]]; then
  echo "Thiếu mirror-registry.tar.gz (tải từ Red Hat Console)"; exit 1
fi

tar zxvf mirror-registry.tar.gz
sudo ./mirror-registry install \
  --targetHostname $(hostname -f) \
  --quayRoot /etc/quay-install \
  --initUser ${REGISTRY_USER} \
  --initPassword ${REGISTRY_PASS}

echo "Mirror registry chạy tại: https://${REGISTRY_FQDN}"
