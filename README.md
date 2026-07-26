# OpenSearch on Kubernetes

Helm-based OpenSearch + Dashboards deployment for a small Kubernetes cluster (**1 control-plane + 2 workers**), co-located with an existing Kafka install.

## What gets deployed

| Component | Details |
|-----------|---------|
| OpenSearch | 2 replicas (master+data+ingest), OpenSearch **2.19.6** |
| Dashboards | 1 replica, NodePort **30561** |
| Namespace | `opensearch` |
| Persistence | 20Gi PVC per OpenSearch pod (default StorageClass) |
| Security | Demo security plugin + strong admin password secret |

Pods are scheduled **only on worker nodes** (control-plane excluded) and prefer one OpenSearch pod per worker.

## Prerequisites

- Working `kubectl` context to your cluster
- Helm 3
- A default StorageClass (or set `persistence.storageClass` in `deploy/helm/opensearch-values.yaml`)
- Enough free memory on workers (~2Gi per OpenSearch pod + ~512Mi for Dashboards; Kafka already running)

## Deploy

```bash
# optional: export ADMIN_PASSWORD='YourStr0ngPass!'
./deploy/scripts/deploy.sh
```

The script:

1. Adds the official OpenSearch Helm repo
2. Creates the `opensearch` namespace
3. Creates `opensearch-admin-credentials`
4. Installs OpenSearch + Dashboards with `helm upgrade --install`
5. Prints endpoints and credentials

## Verify

```bash
./deploy/scripts/verify.sh
```

Dashboards UI: `http://<worker-node-ip>:30561`  
Login: `admin` / (password printed by deploy, or from the secret)

```bash
kubectl -n opensearch get secret opensearch-admin-credentials \
  -o jsonpath='{.data.OPENSEARCH_INITIAL_ADMIN_PASSWORD}' | base64 -d; echo
```

In-cluster OpenSearch API:

```text
https://opensearch-cluster-master.opensearch.svc.cluster.local:9200
```

## Undeploy

```bash
./deploy/scripts/undeploy.sh
# also remove data volumes:
DELETE_PVC=true ./deploy/scripts/undeploy.sh
# also remove namespace:
DELETE_NS=true DELETE_PVC=true ./deploy/scripts/undeploy.sh
```

## Layout

```text
deploy/
  helm/
    opensearch-values.yaml
    opensearch-dashboards-values.yaml
  manifests/
    namespace.yaml
    admin-secret.yaml.tpl
  scripts/
    deploy.sh
    verify.sh
    undeploy.sh
```

## Tuning for 2 workers + Kafka

Defaults are conservative so Kafka and OpenSearch can share the workers:

- OpenSearch heap: `1g` (`opensearchJavaOpts`)
- Memory request/limit: `2Gi` per OS node
- Replicas: `2` with soft anti-affinity
- PVC: `20Gi` each

Raise heap/resources only if workers have spare capacity.

## Kafka → OpenSearch

Kafka is assumed already running. Common pattern: Kafka Connect + OpenSearch sink connector writing topics into indices. Point the connector at:

```text
https://opensearch-cluster-master.opensearch.svc.cluster.local:9200
```

with the `admin` credentials (or a dedicated OpenSearch user). Connector install is out of scope of this package.

## Notes

- Security uses the OpenSearch demo configuration — fine for lab/dev; replace certs/users before production.
- `sysctlInit` sets `vm.max_map_count` via a privileged init container.
- If your StorageClass name is not the cluster default, set it under `persistence.storageClass` in `deploy/helm/opensearch-values.yaml`.
