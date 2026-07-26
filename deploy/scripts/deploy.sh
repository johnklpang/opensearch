#!/usr/bin/env bash
# Deploy OpenSearch + Dashboards to an existing Kubernetes cluster.
# Prerequisites: kubectl context set, helm 3+, cluster with StorageClass (or edit persistence).
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
NAMESPACE="${NAMESPACE:-opensearch}"
RELEASE_OS="${RELEASE_OS:-opensearch}"
RELEASE_OSD="${RELEASE_OSD:-opensearch-dashboards}"
CHART_VERSION="${CHART_VERSION:-2.38.0}"
DASHBOARDS_CHART_VERSION="${DASHBOARDS_CHART_VERSION:-2.34.0}"
ADMIN_PASSWORD="${ADMIN_PASSWORD:-}"
WAIT_TIMEOUT="${WAIT_TIMEOUT:-600s}"

log() { printf '==> %s\n' "$*"; }
die() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }

need() { command -v "$1" >/dev/null 2>&1 || die "missing required command: $1"; }

need kubectl
need helm
need openssl

kubectl cluster-info >/dev/null 2>&1 || die "kubectl cannot reach a cluster — set KUBECONFIG / context first"

log "Cluster nodes:"
kubectl get nodes -o wide || true

log "Adding OpenSearch Helm repo"
helm repo add opensearch https://opensearch-project.github.io/helm-charts/ >/dev/null 2>&1 || true
helm repo update opensearch >/dev/null

log "Creating namespace ${NAMESPACE}"
kubectl apply -f "${ROOT_DIR}/deploy/manifests/namespace.yaml"

if [[ -z "${ADMIN_PASSWORD}" ]]; then
  # OpenSearch requires a strong password (upper, lower, digit, special, length).
  ADMIN_PASSWORD="$(openssl rand -base64 24 | tr -d '/+=' | head -c 20)Aa1!"
  log "Generated admin password (save this): ${ADMIN_PASSWORD}"
else
  log "Using ADMIN_PASSWORD from environment"
fi

log "Applying admin credentials secret"
sed "s|__ADMIN_PASSWORD__|${ADMIN_PASSWORD}|g" \
  "${ROOT_DIR}/deploy/manifests/admin-secret.yaml.tpl" \
  | kubectl apply -f -

log "Installing OpenSearch (${RELEASE_OS})"
helm upgrade --install "${RELEASE_OS}" opensearch/opensearch \
  --namespace "${NAMESPACE}" \
  --version "${CHART_VERSION}" \
  --values "${ROOT_DIR}/deploy/helm/opensearch-values.yaml" \
  --wait \
  --timeout "${WAIT_TIMEOUT}"

log "Installing OpenSearch Dashboards (${RELEASE_OSD})"
helm upgrade --install "${RELEASE_OSD}" opensearch/opensearch-dashboards \
  --namespace "${NAMESPACE}" \
  --version "${DASHBOARDS_CHART_VERSION}" \
  --values "${ROOT_DIR}/deploy/helm/opensearch-dashboards-values.yaml" \
  --wait \
  --timeout "${WAIT_TIMEOUT}"

log "Waiting for pods to become Ready"
kubectl -n "${NAMESPACE}" wait --for=condition=ready pod \
  -l app.kubernetes.io/component=opensearch-cluster-master \
  --timeout="${WAIT_TIMEOUT}" || \
kubectl -n "${NAMESPACE}" wait --for=condition=ready pod \
  -l app.kubernetes.io/name=opensearch \
  --timeout="${WAIT_TIMEOUT}" || true

kubectl -n "${NAMESPACE}" get pods,svc,pvc -o wide

cat <<EOF

OpenSearch deployed in namespace: ${NAMESPACE}

Endpoints (in-cluster):
  OpenSearch API : https://opensearch-cluster-master.${NAMESPACE}.svc.cluster.local:9200
  Dashboards     : http://opensearch-dashboards.${NAMESPACE}.svc.cluster.local:5601

Dashboards NodePort: 30561  (http://<any-worker-ip>:30561)

Credentials:
  username: admin
  password: ${ADMIN_PASSWORD}

Quick health check:
  kubectl -n ${NAMESPACE} exec -it sts/opensearch-cluster-master -- \\
    curl -sk -u admin:'${ADMIN_PASSWORD}' https://localhost:9200/_cluster/health?pretty

Uninstall:
  ${ROOT_DIR}/deploy/scripts/undeploy.sh
EOF
