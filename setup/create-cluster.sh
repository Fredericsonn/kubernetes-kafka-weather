#!/bin/bash
set -euo pipefail

CLUSTER_NAME="kafka-cluster"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if kind get clusters | grep -qx "$CLUSTER_NAME"; then
  echo "Cluster '$CLUSTER_NAME' already exists"
else
  echo "==> Creating kind cluster '$CLUSTER_NAME'..."
  kind create cluster --config "$SCRIPT_DIR/kind-config.yaml"
fi

echo "==> Current clusters:"
kind get clusters

echo ""
echo "==> kubectl context:"
kubectl config current-context

echo ""
echo "==> Nodes:"
kubectl get nodes