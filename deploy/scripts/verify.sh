#!/usr/bin/env bash
# Post-deploy health checks for OpenSearch.
set -euo pipefail

NAMESPACE="${NAMESPACE:-opensearch}"
STS="${STS:-opensearch-cluster-master}"

log() { printf '==> %s\n' "$*"; }
die() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }

command -v kubectl >/dev/null || die "kubectl not found"
kubectl -n "${NAMESPACE}" get sts "${STS}" >/dev/null || die "StatefulSet ${STS} not found in ${NAMESPACE}"

PASSWORD="$(kubectl -n "${NAMESPACE}" get secret opensearch-admin-credentials \
  -o jsonpath='{.data.OPENSEARCH_INITIAL_ADMIN_PASSWORD}' | base64 -d)"

log "Pods / Services / PVCs"
kubectl -n "${NAMESPACE}" get pods,svc,pvc -o wide

log "Cluster health"
kubectl -n "${NAMESPACE}" exec "sts/${STS}" -- \
  curl -sk -u "admin:${PASSWORD}" "https://localhost:9200/_cluster/health?pretty"

log "Nodes"
kubectl -n "${NAMESPACE}" exec "sts/${STS}" -- \
  curl -sk -u "admin:${PASSWORD}" "https://localhost:9200/_cat/nodes?v"

log "Dashboards service"
kubectl -n "${NAMESPACE}" get svc -l app.kubernetes.io/name=opensearch-dashboards -o wide || \
  kubectl -n "${NAMESPACE}" get svc | grep -i dashboard || true

log "OK"
