
# ==========================================
# AWS Load Balancer Controller Installation
# ==========================================

$ErrorActionPreference = "Stop"

# Cluster configuration
$CLUSTER_NAME = "production-eks-cluster"
$AWS_REGION = "ap-south-1"
$LBC_VERSION = "3.6.3"

# Replace with the IAM role ARN created for this controller
$LBC_ROLE_ARN = "arn:aws:iam::123456789012:role/AmazonEKSLoadBalancerControllerRole"

Write-Host "Checking AWS identity..."

aws sts get-caller-identity
if ($LASTEXITCODE -ne 0) {
    throw "AWS authentication failed."
}

Write-Host "Getting EKS cluster details..."

$VPC_ID = aws eks describe-cluster `
    --name $CLUSTER_NAME `
    --region $AWS_REGION `
    --query "cluster.resourcesVpcConfig.vpcId" `
    --output text

if ($LASTEXITCODE -ne 0 -or !$VPC_ID) {
    throw "Unable to retrieve EKS VPC ID."
}

Write-Host "VPC ID: $VPC_ID"

# Update kubeconfig
aws eks update-kubeconfig `
    --name $CLUSTER_NAME `
    --region $AWS_REGION

if ($LASTEXITCODE -ne 0) {
    throw "Unable to update kubeconfig."
}

# Create Kubernetes service account
kubectl create serviceaccount aws-load-balancer-controller `
    --namespace kube-system `
    --dry-run=client -o yaml |
    kubectl apply -f -

if ($LASTEXITCODE -ne 0) {
    throw "Service account creation failed."
}

# Associate IAM role with service account
kubectl annotate serviceaccount aws-load-balancer-controller `
    --namespace kube-system `
    eks.amazonaws.com/role-arn=$LBC_ROLE_ARN `
    --overwrite

if ($LASTEXITCODE -ne 0) {
    throw "Service account annotation failed."
}

# Add Helm repository
helm repo add eks https://aws.github.io/eks-charts

helm repo update eks

# Install AWS Load Balancer Controller
helm upgrade --install aws-load-balancer-controller `
    eks/aws-load-balancer-controller `
    --namespace kube-system `
    --version $LBC_VERSION `
    --set clusterName=$CLUSTER_NAME `
    --set region=$AWS_REGION `
    --set vpcId=$VPC_ID `
    --set serviceAccount.create=false `
    --set serviceAccount.name=aws-load-balancer-controller `
    --wait

if ($LASTEXITCODE -ne 0) {
    throw "AWS Load Balancer Controller installation failed."
}

# Verify installation
kubectl rollout status deployment/aws-load-balancer-controller `
    --namespace kube-system `
    --timeout=180s

kubectl get deployment aws-load-balancer-controller -n kube-system

Write-Host "AWS Load Balancer Controller installation completed."
