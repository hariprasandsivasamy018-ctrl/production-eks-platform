
#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="monitoring"
CHART_VERSION="${CHART_VERSION:-82.10.0}"

# Locate values.yaml relative to this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VALUES_FILE="$SCRIPT_DIR/values.yaml"

if [[ ! -f "$VALUES_FILE" ]]; then
  echo "ERROR: values.yaml not found at $VALUES_FILE"
  exit 1
fi

echo "Creating monitoring namespace..."
kubectl create namespace "$NAMESPACE" \
  --dry-run=client -o yaml | kubectl apply -f -

echo "Adding Prometheus Helm repository..."
helm repo add prometheus-community \
  https://prometheus-community.github.io/helm-charts

helm repo update prometheus-community

echo "Installing Prometheus and Grafana..."
helm upgrade --install monitoring \
  prometheus-community/kube-prometheus-stack \
  --namespace "$NAMESPACE" \
  --version "$CHART_VERSION" \
  --values "$VALUES_FILE" \
  --wait

echo "Verifying monitoring components..."
kubectl get pods -n "$NAMESPACE"
kubectl get services -n "$NAMESPACE"

echo "Monitoring installation completed."
