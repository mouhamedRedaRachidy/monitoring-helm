#!/bin/bash

# Variables
PROMETHEUS_RELEASENAME="prometheus"
GRAFANA_RELEASENAME="grafana"
NAMESPACE="monitoring"
PROMETHEUS_SVC="prometheus-server"
GRAFANA_SVC="grafana"
# Variables

# Add repos
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts

# Update repos
helm repo update

# Create namespace
kubectl create ns $NAMESPACE || true

# Deploy Prometheus and Grafana
helm upgrade $PROMETHEUS_RELEASENAME oci://ghcr.io/prometheus-community/charts/prometheus --namespace $NAMESPACE --values="$PWD/Prometheus/values-prometheus.yaml"
helm upgrade $GRAFANA_RELEASENAME oci://ghcr.io/grafana-community/helm-charts/grafana --namespace $NAMESPACE --values="$PWD/Grafana/values-grafana.yaml"

# Wait for the pods to start
sleep 60s

PROMETHEUS_URL="http://localhost:9090"
GRAFANA_URL="http://localhost:3000"

kubectl port-forward -n monitoring svc/$PROMETHEUS_SVC 9090:80 &
kubectl port-forward -n monitoring svc/$GRAFANA_SVC 3000:80 &

sleep 5

# Reveal Prometheus and Grafana URL
echo "Prometheus URL: $PROMETHEUS_URL"
echo "Grafana URL: $GRAFANA_URL"


# Open URL on browser
xdg-open $PROMETHEUS_URL
xdg-open $GRAFANA_URL

