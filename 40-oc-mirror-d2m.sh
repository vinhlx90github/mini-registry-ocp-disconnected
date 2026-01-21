#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

# Chạy trong enclave
echo "${REGISTRY_PASS}" | podman login --username "${REGISTRY_USER}" --password-stdin "https://${REGISTRY_FQDN}" || true

oc mirror --from ${WORKDIR} docker://${REGISTRY_FQDN}/${REGISTRY_NAMESPACE} --v2

echo "D2M hoàn tất. Manifests ở ${WORKDIR}/working-dir/cluster-resources"
