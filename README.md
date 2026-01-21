# Mini Registry for Disconnected OCP Installation (v1)

Repo này chứa **phiên bản v1** của quy trình triển khai **mini‑registry (mirror‑registry/Quay)** và **mirror nội dung OCP + Operators** để cài đặt **OpenShift** trong môi trường **disconnected/air‑gapped**.

> Bạn có thể lab với v1 này, sau đó tạo các nhánh/tag `v2`, `v3`… để cập nhật pipeline, danh mục Operators, hay chuyển sang kiến trúc HA Quay.

## Cấu trúc
```
mini-registry-ocp-disconnected/
├── 00-env.sh
├── 10-install-mirror-registry.sh
├── 20-prepare-pull-secret.sh
├── imageset-config.yaml
├── 30-oc-mirror-m2d.sh
├── 40-oc-mirror-d2m.sh
├── 50-apply-cluster-resources.sh
├── 60-disable-default-operatorhub.yaml
└── README.md
```

## Cách dùng nhanh
1) Sửa biến trong `00-env.sh`
2) Đặt `pull-secret.rhd.json` (tải từ console.redhat.com) cạnh các script
3) Chạy `./10-install-mirror-registry.sh` (nếu chưa có registry)
4) Chạy `./20-prepare-pull-secret.sh`
5) **Online host**: `./30-oc-mirror-m2d.sh` → copy TAR trong `oc-mirror-work/` sang enclave
6) **Enclave**: `./40-oc-mirror-d2m.sh`
7) **Cluster**: `./50-apply-cluster-resources.sh` ; (khuyến nghị) `oc apply -f 60-disable-default-operatorhub.yaml`

## Ghi chú
- v1 này dùng **oc‑mirror v2** (đề xuất cho OCP 4.20). Bạn có thể mở rộng `imageset-config.yaml` theo nhu cầu.
- Đảm bảo đủ dung lượng đĩa cho bước m2d/d2m.

**Nguồn tham khảo (Red Hat docs):**
- oc‑mirror v2 & disconnected OCP 4.20
- Mirror registry for Red Hat OpenShift
- Mirroring & update images (oc adm vs oc‑mirror)
