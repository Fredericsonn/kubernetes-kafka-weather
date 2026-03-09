#!/bin/bash
set -euo pipefail

CLUSTER_NAME="kafka-cluster"
IMAGE_NAME="kafka-python-app:1.0"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> Building Python image..."
docker build -t "$IMAGE_NAME" "$REPO_ROOT/app"

echo "==> Loading image into kind cluster '$CLUSTER_NAME'..."
kind load docker-image "$IMAGE_NAME" --name "$CLUSTER_NAME"

echo ""
echo "==> Available local image:"
docker images | grep "kafka-python-app" || true