#!/usr/bin/env bash
set -euo pipefail

# ====== SỬA CHO PHÙ HỢP HẠ TẦNG ======
export REGISTRY_FQDN="registry.ssc.local:8443"
export REGISTRY_USER="init"
export REGISTRY_PASS="<StrongPassword>"
export REGISTRY_NAMESPACE="ocp"

# Kênh OCP & kiến trúc
export OCP_CHANNEL="stable-4.20"
export ARCH="x86_64"

# Catalog Red Hat cho OCP 4.20
export REDHAT_INDEX="registry.redhat.io/redhat/redhat-operator-index:v4.20"

# Thư mục làm việc
export WORKDIR="$(pwd)/oc-mirror-work"
mkdir -p "${WORKDIR}"

# Pull-secret sau khi hợp nhất
export DOCKERCFG="${HOME}/.docker/config.json"

# Proxy (tuỳ chọn)
# export HTTP_PROXY="http://proxy.host:3128"
# export HTTPS_PROXY="http://proxy.host:3128"
# export NO_PROXY="127.0.0.1,localhost,${REGISTRY_FQDN}"
