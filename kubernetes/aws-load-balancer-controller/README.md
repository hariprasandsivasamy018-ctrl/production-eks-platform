
# AWS Load Balancer Controller

The AWS Load Balancer Controller manages AWS Elastic Load Balancing
resources for Kubernetes applications running on Amazon EKS.

## Components

- IAM policy
- IAM controller role
- Kubernetes ServiceAccount
- Helm installation
- Ingress resources

## Prerequisites

1. EKS cluster must be running.
2. AWS CLI, kubectl and Helm must be installed.
3. EKS OIDC provider must be configured.
4. Controller IAM role must have the required policy.
5. IAM role must trust the correct Kubernetes ServiceAccount.

## Installation

1. Download the official iam-policy.json.
2. Create the IAM policy.
3. Create the controller IAM role with IRSA trust.
4. Attach the IAM policy to the role.
5. Update the role ARN in install.ps1.
6. Execute:

   .\install.ps1

## Verification

kubectl get deployment aws-load-balancer-controller -n kube-system

kubectl get pods -n kube-system

kubectl get serviceaccount aws-load-balancer-controller -n kube-system

## Expected Result

AWS Load Balancer Controller deployment should become available.
