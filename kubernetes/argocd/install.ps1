
# ==========================================
# Argo CD Installation
# ==========================================

$ErrorActionPreference = "Stop"

$NAMESPACE = "argocd"
$ARGOCD_VERSION = "9.4.3"

Write-Host "Creating Argo CD namespace..."

kubectl create namespace $NAMESPACE `
    --dry-run=client -o yaml | kubectl apply -f -

if ($LASTEXITCODE -ne 0) {
    throw "Namespace creation failed."
}

Write-Host "Adding Argo CD Helm repository..."

helm repo add argo https://argoproj.github.io/argo-helm

helm repo update argo

if ($LASTEXITCODE -ne 0) {
    throw "Helm repository update failed."
}

Write-Host "Installing Argo CD..."

helm upgrade --install argocd argo/argo-cd `
    --namespace $NAMESPACE `
    --version $ARGOCD_VERSION `
    --set server.service.type=ClusterIP `
    --wait

if ($LASTEXITCODE -ne 0) {
    throw "Argo CD installation failed."
}

Write-Host "Checking Argo CD pods..."

kubectl get pods -n $NAMESPACE

Write-Host "Argo CD installation completed."
