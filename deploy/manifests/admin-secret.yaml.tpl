# Template rendered by scripts/deploy.sh — do not apply directly.
apiVersion: v1
kind: Secret
metadata:
  name: opensearch-admin-credentials
  namespace: opensearch
  labels:
    app.kubernetes.io/name: opensearch
type: Opaque
stringData:
  OPENSEARCH_INITIAL_ADMIN_PASSWORD: "__ADMIN_PASSWORD__"
  username: admin
