
#!/usr/bin/env bash
set -euo pipefail

# Configuration
CLUSTER_NAME="${CLUSTER_NAME:-production-eks-cluster}"
AWS_REGION="${AWS_REGION:-ap-south-1}"
LBC_VERSION="${LBC_VERSION:-3.6.3}"

# Supply your pre-created IAM role ARN
LBC_ROLE_ARN="${LBC_ROLE_ARN:?Set LBC_ROLE_ARN}"

echo "Checking AWS identity..."
aws sts get-caller-identity

echo "Updating kubeconfig..."
aws eks update-kubeconfig \
  --name "$CLUSTER_NAME" \
  --region "$AWS_REGION"

VPC_ID=$(aws eks describe-cluster \
  --name "$CLUSTER_NAME" \
  --region "$AWS_REGION" \
  --query "cluster.resourcesVpcConfig.vpcId" \
  --output text)

echo "Creating service account..."
kubectl create serviceaccount aws-load-balancer-controller \
  --namespace kube-system \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl annotate serviceaccount aws-load-balancer-controller \
  --namespace kube-system \
  "eks.amazonaws.com/role-arn=$LBC_ROLE_ARN" \
  --overwrite

echo "Adding Helm repository..."
helm repo add eks https://aws.github.io/eks-charts
helm repo update eks

echo "Installing AWS Load Balancer Controller..."
helm upgrade --install aws-load-balancer-controller \
  eks/aws-load-balancer-controller \
  --namespace kube-system \
  --version "$LBC_VERSION" \
  --set "clusterName=$CLUSTER_NAME" \
  --set "region=$AWS_REGION" \
  --set "vpcId=$VPC_ID" \
  --set serviceAccount.create=false \
  --set serviceAccount.name=aws-load-balancer-controller \
  --wait

echo "Verifying installation..."
kubectl rollout status deployment/aws-load-balancer-controller \
  --namespace kube-system

kubectl get pods -n kube-system \
  -l app.kubernetes.io/name=aws-load-balancer-controller

echo "AWS Load Balancer Controller installation completed."
