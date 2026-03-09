#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "========================================"
echo "BOOTSTRAPPING KAFKA + KUBERNETES DEMO"
echo "========================================"

"$SCRIPT_DIR/install-tools.sh"
echo "kubectl, kind and helm installed"
"$SCRIPT_DIR/create-cluster.sh"
echo "cluster created"
"$SCRIPT_DIR/install-kafka.sh"
echo "kafka installed"
"$SCRIPT_DIR/build-image.sh"
echo "consumer and producer workers image built"
"$SCRIPT_DIR/deploy-app.sh"
echo "app deployed"

echo ""
echo "========================================"
echo "SETUP COMPLETE"
echo "========================================"
echo "Next step:"
echo "  ./scripts/watch-consumer.sh"
