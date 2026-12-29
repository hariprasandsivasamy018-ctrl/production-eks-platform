
# Argo CD - GitOps

Argo CD is a GitOps continuous delivery tool for Kubernetes.

## Features

- Git repository integration
- Automated deployment synchronization
- Application health monitoring
- Automatic drift detection
- Rollback support

## Installation

Prerequisites:
- EKS cluster
- kubectl
- Helm

Execute:

    .\install.ps1

## Verification

    kubectl get pods -n argocd
    kubectl get svc -n argocd

## Access

Argo CD is configured with ClusterIP.
An AWS ALB Ingress will provide external HTTPS access after DNS
and certificate configuration.
