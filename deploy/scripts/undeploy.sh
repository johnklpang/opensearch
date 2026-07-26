#!/usr/bin/env bash
# Remove OpenSearch + Dashboards Helm releases and (optionally) PVCs.
set -euo pipefail

NAMESPACE="${NAMESPACE:-opensearch}"
RELEASE_OS="${RELEASE_OS:-opensearch}"
RELEASE_OSD="${RELEASE_OSD:-opensearch-dashboards}"
DELETE_PVC="${DELETE_PVC:-false}"
DELETE_NS="${DELETE_NS:-false}"

log() { printf '==> %s\n' "$*"; }

log "Uninstalling Helm releases"
helm uninstall "${RELEASE_OSD}" -n "${NAMESPACE}" 2>/dev/null || true
helm uninstall "${RELEASE_OS}" -n "${NAMESPACE}" 2>/dev/null || true

kubectl -n "${NAMESPACE}" delete secret opensearch-admin-credentials --ignore-not-found

if [[ "${DELETE_PVC}" == "true" ]]; then
  log "Deleting PVCs in ${NAMESPACE}"
  kubectl -n "${NAMESPACE}" delete pvc --all --ignore-not-found
fi

if [[ "${DELETE_NS}" == "true" ]]; then
  log "Deleting namespace ${NAMESPACE}"
  kubectl delete namespace "${NAMESPACE}" --ignore-not-found
fi

log "Done"
