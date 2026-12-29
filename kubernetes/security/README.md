
# Kubernetes Security

This directory contains Kubernetes security configurations.

## Files

- resourcequota.yaml
  - Limits namespace-level CPU, memory, pod and storage consumption.

- limitrange.yaml
  - Defines default and maximum resource requests and limits for containers.

- networkpolicy-default-deny.yaml
  - Blocks ingress and egress traffic by default.

- pod-security-labels.yaml
  - Enforces Kubernetes Pod Security Standards.

## Deployment

Create the production namespace first:

kubectl create namespace production

Apply the configurations:

kubectl apply -f resourcequota.yaml
kubectl apply -f limitrange.yaml
kubectl apply -f networkpolicy-default-deny.yaml

Apply Pod Security labels:

kubectl apply -f pod-security-labels.yaml

## Validation

kubectl get resourcequota -n production
kubectl get limitrange -n production
kubectl get networkpolicy -n production
kubectl get namespace production --show-labels

## Important

The default-deny NetworkPolicy blocks all ingress and egress traffic.
Add appropriate allow policies for DNS and application communication
before deploying workloads.
