
$ErrorActionPreference = "Stop"

$NAMESPACE = "monitoring"
$CHART_VERSION = "82.10.0"

Write-Host "Creating monitoring namespace..."

kubectl create namespace $NAMESPACE `
    --dry-run=client -o yaml | kubectl apply -f -

if ($LASTEXITCODE -ne 0) {
    throw "Namespace creation failed."
}

Write-Host "Adding Prometheus Helm repository..."

helm repo add prometheus-community `
    https://prometheus-community.github.io/helm-charts

helm repo update prometheus-community

if ($LASTEXITCODE -ne 0) {
    throw "Helm repository update failed."
}

Write-Host "Installing kube-prometheus-stack..."

helm upgrade --install monitoring `
    prometheus-community/kube-prometheus-stack `
    --namespace $NAMESPACE `
    --version $CHART_VERSION `
    --values values.yaml `
    --wait

if ($LASTEXITCODE -ne 0) {
    throw "Monitoring installation failed."
}

kubectl get pods -n $NAMESPACE

Write-Host "Monitoring installation completed."
