
#!/usr/bin/env bash
set -euo pipefail

# Configuration
CLUSTER_NAME="${CLUSTER_NAME:-production-eks-cluster}"
AWS_REGION="${AWS_REGION:-us-east-1}"
KARPENTER_VERSION="${KARPENTER_VERSION:-1.16.0}"
KARPENTER_NAMESPACE="karpenter"

# Supply these values before execution
KARPENTER_CONTROLLER_ROLE_ARN="${KARPENTER_CONTROLLER_ROLE_ARN:?Set KARPENTER_CONTROLLER_ROLE_ARN}"
KARPENTER_INTERRUPTION_QUEUE="${KARPENTER_INTERRUPTION_QUEUE:?Set KARPENTER_INTERRUPTION_QUEUE}"

echo "Checking AWS identity..."
aws sts get-caller-identity

echo "Updating kubeconfig..."
aws eks update-kubeconfig \
  --name "$CLUSTER_NAME" \
  --region "$AWS_REGION"

echo "Getting cluster endpoint..."
CLUSTER_ENDPOINT=$(aws eks describe-cluster \
  --name "$CLUSTER_NAME" \
  --region "$AWS_REGION" \
  --query "cluster.endpoint" \
  --output text)

echo "Checking Kubernetes nodes..."
kubectl get nodes

echo "Installing Karpenter..."
helm upgrade --install karpenter \
  oci://public.ecr.aws/karpenter/karpenter \
  --version "$KARPENTER_VERSION" \
  --namespace "$KARPENTER_NAMESPACE" \
  --create-namespace \
  --set "settings.clusterName=$CLUSTER_NAME" \
  --set "settings.clusterEndpoint=$CLUSTER_ENDPOINT" \
  --set "settings.interruptionQueue=$KARPENTER_INTERRUPTION_QUEUE" \
  --set-string "serviceAccount.annotations.eks\.amazonaws\.com/role-arn=$KARPENTER_CONTROLLER_ROLE_ARN" \
  --wait

echo "Verifying Karpenter..."
kubectl get pods -n "$KARPENTER_NAMESPACE"
kubectl get deployment -n "$KARPENTER_NAMESPACE"

echo "Karpenter installation completed."
