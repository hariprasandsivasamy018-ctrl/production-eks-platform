
# Prometheus and Grafana Monitoring

Monitoring stack deployed using kube-prometheus-stack.

## Components

- Prometheus
- Grafana
- Alertmanager
- Node Exporter
- Kube State Metrics

## Installation

    .\install.ps1

## Verification

    kubectl get pods -n monitoring
    kubectl get svc -n monitoring
    kubectl get pvc -n monitoring

## Access Grafana

    kubectl port-forward svc/monitoring-grafana 3000:80 -n monitoring

Open:

    http://localhost:3000

## Access Prometheus

Find the Prometheus service:

    kubectl get svc -n monitoring

Use port-forward with the service name and port shown.
