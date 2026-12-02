#!/bin/bash
PROMETHEUS_SVC="prometheus-server"
GRAFANA_SVC="grafana"

PROMETHEUS_URL="http://localhost:9090"
GRAFANA_URL="http://localhost:3000"

kubectl port-forward -n monitoring svc/$PROMETHEUS_SVC 9090:80 &
kubectl port-forward -n monitoring svc/$GRAFANA_SVC 3000:80 &

echo "Prometheus URL: $PROMETHEUS_URL"
echo "Grafana URL: $GRAFANA_URL"