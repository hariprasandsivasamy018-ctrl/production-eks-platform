
# Production EKS Platform - Deployment Checklist

This checklist tracks deployment and validation activities.

## Phase 1 - AWS and EKS Prerequisites

- [ ] AWS account access available.
- [ ] AWS CLI installed and configured.
- [ ] kubectl installed.
- [ ] Helm installed.
- [ ] EKS cluster created.
- [ ] Cluster IAM role configured.
- [ ] Worker node IAM role configured.
- [ ] Required cluster and worker policies attached.
- [ ] kubectl connectivity verified.
- [ ] Worker nodes registered and Ready.

## Phase 2 - Networking and Terraform

- [ ] Review VPC Terraform module.
- [ ] Verify public and private subnets.
- [ ] Verify subnet tags for AWS Load Balancer Controller.
- [ ] Configure Karpenter discovery tags.
- [ ] Create Terraform state S3 bucket.
- [ ] Enable bucket versioning and encryption.
- [ ] Verify Terraform state locking.
- [ ] Validate Terraform modules.

## Phase 3 - Karpenter

- [ ] Create Karpenter controller IAM role.
- [ ] Attach required controller permissions.
- [ ] Configure OIDC trust relationship.
- [ ] Create Karpenter interruption SQS queue.
- [ ] Configure EventBridge interruption events.
- [ ] Install Karpenter.
- [ ] Create EC2NodeClass.
- [ ] Create NodePool.
- [ ] Verify Karpenter controller pods.
- [ ] Test dynamic node provisioning.
- [ ] Verify node termination and consolidation.

## Phase 4 - AWS Load Balancer Controller

- [ ] Create LBC IAM policy.
- [ ] Create LBC IAM role.
- [ ] Configure OIDC trust relationship.
- [ ] Install AWS Load Balancer Controller.
- [ ] Verify controller pods.
- [ ] Test ALB Ingress creation.

## Phase 5 - Argo CD

- [ ] Install Argo CD.
- [ ] Verify Argo CD pods.
- [ ] Configure Git repository access.
- [ ] Apply Argo CD Application manifest.
- [ ] Verify repository synchronization.
- [ ] Verify application health.
- [ ] Test automatic synchronization.
- [ ] Test self-healing.

## Phase 6 - Monitoring

- [ ] Install kube-prometheus-stack.
- [ ] Verify Prometheus pods.
- [ ] Verify Grafana pods.
- [ ] Verify Alertmanager.
- [ ] Configure persistent storage.
- [ ] Access Grafana.
- [ ] Verify Kubernetes metrics.
- [ ] Create application monitoring dashboard.

## Phase 7 - Application Deployment

- [ ] Build Flask Docker image.
- [ ] Create Amazon ECR repository.
- [ ] Push application image to ECR.
- [ ] Update Helm values.yaml.
- [ ] Validate Helm chart.
- [ ] Deploy application using Argo CD.
- [ ] Verify Deployment.
- [ ] Verify Pods.
- [ ] Verify Service.
- [ ] Test application health endpoint.
- [ ] Test readiness endpoint.
- [ ] Verify application access.

## Phase 8 - Kubernetes Security

- [ ] Create production namespace.
- [ ] Apply Pod Security labels.
- [ ] Apply ResourceQuota.
- [ ] Apply LimitRange.
- [ ] Configure DNS allow NetworkPolicy.
- [ ] Configure application communication policies.
- [ ] Apply default-deny NetworkPolicy.
- [ ] Verify security configurations.

## Phase 9 - Final Validation

- [ ] Test application scaling.
- [ ] Test Karpenter node provisioning.
- [ ] Test pod rescheduling.
- [ ] Verify monitoring dashboards.
- [ ] Verify ALB health.
- [ ] Test Argo CD self-healing.
- [ ] Review AWS resource costs.
- [ ] Document troubleshooting scenarios.
- [ ] Capture project screenshots.

## Project Completion

Deployment is considered complete only after the components have been deployed and their integration has been validated.
