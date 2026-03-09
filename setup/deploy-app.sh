#!/bin/bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> Deploying consumer..."
kubectl apply -f "$REPO_ROOT/k8s/consumer.yaml"

echo "==> Deploying producer..."
kubectl apply -f "$REPO_ROOT/k8s/producer.yaml"

echo ""
echo "==> Waiting for deployments..."
kubectl rollout status deployment/kafka-consumer --timeout=180s
kubectl rollout status deployment/kafka-producer --timeout=180s

echo ""
echo "==> Pods:"
kubectl get pods