#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

# 1) Kiểm tra pull-secret Red Hat
[[ -f ./pull-secret.rhd.json ]] || { echo "Thiếu ./pull-secret.rhd.json"; exit 1; }

# 2) Đăng nhập registry nội bộ -> tạo privaterepo.json
echo "${REGISTRY_PASS}" | podman login --authfile ./privaterepo.json \
  --username "${REGISTRY_USER}" --password-stdin "https://${REGISTRY_FQDN}" || true

# 3) Hợp nhất pull-secret
python3 - <<'PY'
import json
with open('pull-secret.rhd.json') as f: rh = json.load(f)
with open('privaterepo.json') as f: pr = json.load(f)
merged = {"auths": {}}
merged["auths"].update(rh.get("auths", {}))
merged["auths"].update(pr.get("auths", {}))
open('merged.pull-secret.json','w').write(json.dumps(merged, indent=2))
PY

mkdir -p $(dirname "${DOCKERCFG}")
cp -v merged.pull-secret.json "${DOCKERCFG}"

echo "Done: pull-secret merged tại ${DOCKERCFG}"
