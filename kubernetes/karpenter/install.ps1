
# ==========================================
# Karpenter Installation
# ==========================================

# Set cluster details
$env:CLUSTER_NAME = "production-eks-cluster"
$env:AWS_REGION = "ap-south-1"

# Karpenter version - pin the version
$env:KARPENTER_VERSION = "1.16.0"

$env:KARPENTER_NAMESPACE = "karpenter"

# Get AWS account ID
$env:AWS_ACCOUNT_ID = aws sts get-caller-identity --query Account --output text

# Get cluster endpoint
$env:CLUSTER_ENDPOINT = aws eks describe-cluster `
    --name $env:CLUSTER_NAME `
    --region $env:AWS_REGION `
    --query "cluster.endpoint" `
    --output text

Write-Host "Cluster: $env:CLUSTER_NAME"
Write-Host "Account: $env:AWS_ACCOUNT_ID"
Write-Host "Endpoint: $env:CLUSTER_ENDPOINT"

# Verify Kubernetes connectivity
kubectl get nodes

# Install Karpenter using Helm
helm registry logout public.ecr.aws

helm upgrade --install karpenter `
    oci://public.ecr.aws/karpenter/karpenter `
    --version $env:KARPENTER_VERSION `
    --namespace $env:KARPENTER_NAMESPACE `
    --create-namespace `
    --set settings.clusterName=$env:CLUSTER_NAME `
    --set settings.clusterEndpoint=$env:CLUSTER_ENDPOINT `
    --wait

# Verify installation
kubectl get pods -n $env:KARPENTER_NAMESPACE
kubectl get deployment -n $env:KARPENTER_NAMESPACE
