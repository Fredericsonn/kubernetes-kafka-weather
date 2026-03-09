#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Adding Bitnami repo..."
helm repo add bitnami https://charts.bitnami.com/bitnami >/dev/null 2>&1 || true
helm repo update

if helm status kafka >/dev/null 2>&1; then
  echo "Kafka release already installed"
else
  echo "==> Installing Kafka..."
  helm install kafka bitnami/kafka -f "$SCRIPT_DIR/kafka-values.yaml"
fi

echo "==> Waiting for Kafka pod..."
kubectl wait --for=condition=Ready pod/kafka-controller-0 --timeout=180s

echo ""
echo "==> Kafka pods:"
kubectl get pods

echo ""
echo "==> Kafka services:"
kubectl get svc