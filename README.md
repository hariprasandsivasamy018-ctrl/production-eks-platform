# production-eks-platform
Production-ready AWS EKS platform using Terraform, Karpenter, Argo CD and Prometheus


# Production EKS Platform

A hands-on DevOps project demonstrating how to build, deploy, secure, scale and monitor applications on Amazon EKS using Terraform, Kubernetes, Karpenter, Helm, Argo CD and Prometheus.

## Project Objectives

- Prepare reusable Terraform infrastructure modules.
- Deploy and manage workloads on Amazon EKS.
- Implement dynamic node provisioning using Karpenter.
- Manage Kubernetes applications using Helm.
- Implement GitOps deployment using Argo CD.
- Integrate AWS Load Balancer Controller.
- Implement monitoring using Prometheus and Grafana.
- Apply Kubernetes security best practices.
- Maintain Linux Bash and Windows PowerShell automation scripts.

## Architecture

Developer
   |
   v
GitHub Repository
   |
   +----------------------+
   |                      |
   v                      v
Application Code       Helm Charts
   |                      |
   v                      v
Docker Image           Argo CD
   |                      |
   v                      v
Amazon ECR ----------> Amazon EKS
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
       Karpenter       Monitoring      Security
          |             |                 |
          v             v                 v
      EC2 Nodes      Prometheus       NetworkPolicy
                     Grafana          ResourceQuota
                                      Pod Security

AWS Load Balancer Controller manages external application access.

## Technology Stack

| Category | Technology |
|---|---|
| Cloud | AWS |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| Container Orchestration | Kubernetes / Amazon EKS |
| Node Autoscaling | Karpenter |
| Package Management | Helm |
| GitOps | Argo CD |
| Load Balancing | AWS Load Balancer Controller |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Automation | Bash and PowerShell |
| Version Control | Git and GitHub |
| Application | Python Flask |

## Repository Structure

```text
production-eks-platform/
|
|-- app/
|   |-- app.py
|   |-- requirements.txt
|   |-- Dockerfile
|   |-- .dockerignore
|
|-- docs/
|   |-- deployment-checklist.md
|
|-- helm-charts/
|   |-- production-eks-app/
|       |-- Chart.yaml
|       |-- values.yaml
|       |-- templates/
|
|-- kubernetes/
|   |-- argocd/
|   |-- aws-load-balancer-controller/
|   |-- karpenter/
|   |-- monitoring/
|   |-- security/
|
|-- terraform/
|   |-- vpc/
|   |-- s3-backend/
|   |-- iam/
|   |-- karpenter-iam/
|
|-- .gitignore
|-- README.md
```

## Infrastructure Components

### Terraform

Terraform modules are prepared for:

- VPC and subnet provisioning.
- S3 remote state storage.
- Karpenter controller IAM integration.

The EKS cluster, cluster IAM role and worker node IAM role are provisioned separately by the project owner.

### Karpenter

Karpenter provides dynamic node provisioning.

When a workload cannot be scheduled because existing nodes lack capacity, Karpenter can provision suitable EC2 nodes.

### AWS Load Balancer Controller

Integrates Kubernetes Ingress resources with AWS Application Load Balancers.

### Argo CD

Implements GitOps deployment.

Argo CD monitors the GitHub repository and reconciles the Kubernetes cluster with the desired application configuration.

### Prometheus and Grafana

Prometheus collects monitoring metrics.

Grafana provides dashboards for visualizing cluster and application performance.

### Kubernetes Security

Includes:

- ResourceQuota
- LimitRange
- NetworkPolicy
- Pod Security Standards

## Application

A simple Python Flask application is included.

Endpoints:

| Endpoint | Purpose |
|---|---|
| `/` | Application information |
| `/health` | Health check |
| `/ready` | Readiness check |

The application runs using Gunicorn inside a non-root Docker container.

## Deployment Workflow

1. Prepare AWS account and EKS prerequisites.
2. Configure VPC and Terraform backend as required.
3. Prepare required IAM roles and policies.
4. Connect kubectl to the EKS cluster.
5. Install Karpenter and configure NodePool and EC2NodeClass.
6. Install AWS Load Balancer Controller.
7. Install Argo CD.
8. Install Prometheus and Grafana.
9. Build the application Docker image.
10. Push the image to Amazon ECR.
11. Configure the Helm chart with the ECR image.
12. Deploy the application using Argo CD.
13. Validate application availability, scaling and monitoring.
14. Apply and validate Kubernetes security policies.

## Automation Scripts

Installation scripts are maintained in both formats:

- `.ps1` for Windows PowerShell.
- `.sh` for Linux and AWS CloudShell.

## Important Notes

- Replace placeholder values before deployment.
- Verify Helm chart and container image versions against the target EKS version.
- Configure IAM permissions and trust relationships before installing AWS integrations.
- Configure NetworkPolicy allow rules before enabling default-deny policies in production.
- Configure DNS and ACM certificates before exposing applications through HTTPS.
- Review AWS costs before provisioning NAT Gateways, EC2 nodes, load balancers and monitoring storage.

## Project Status

This repository contains prepared Terraform modules, Kubernetes manifests, Helm templates and automation scripts.

Actual deployment, integration testing and end-to-end validation are pending execution in the AWS environment.

## Learning Outcomes

This project is intended to demonstrate practical knowledge of:

- AWS infrastructure and networking.
- Terraform modules and remote state.
- Kubernetes workload management.
- Dynamic infrastructure scaling.
- Helm-based deployments.
- GitOps workflows.
- Monitoring and troubleshooting.
- Kubernetes security.
- Cross-platform DevOps automation.
