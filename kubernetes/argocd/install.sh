
#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="argocd"
ARGOCD_VERSION="${ARGOCD_VERSION:-9.4.3}"

echo "Creating Argo CD namespace..."
kubectl create namespace "$NAMESPACE" \
  --dry-run=client -o yaml | kubectl apply -f -

echo "Adding Argo CD Helm repository..."
helm repo add argo https://argoproj.github.io/argo-helm
helm repo update argo

echo "Installing Argo CD..."
helm upgrade --install argocd \
  argo/argo-cd \
  --namespace "$NAMESPACE" \
  --version "$ARGOCD_VERSION" \
  --set server.service.type=ClusterIP \
  --wait

echo "Verifying Argo CD..."
kubectl get pods -n "$NAMESPACE"
kubectl get services -n "$NAMESPACE"

echo "Argo CD installation completed."
