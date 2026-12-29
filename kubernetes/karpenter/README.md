
# Karpenter

Karpenter automatically provisions and manages
EC2 worker nodes based on Kubernetes scheduling requirements.

## Components

- Karpenter Controller
- IAM Controller Role
- EC2NodeClass
- NodePool

## Installation

Run install.ps1 after:

1. EKS cluster creation.
2. Karpenter IAM permissions configuration.
3. Node IAM role creation.
4. Subnet and security group discovery tagging.
5. Kubernetes access configuration.

## Verification

kubectl get pods -n karpenter
kubectl get nodepools
kubectl get ec2nodeclasses
kubectl get nodeclaims
kubectl get nodes
