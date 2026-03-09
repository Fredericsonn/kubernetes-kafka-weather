#!/bin/bash

echo "Watching Kafka consumer logs..."
echo ""

while true; do
    POD=$(kubectl get pods -l app=kafka-consumer -o jsonpath="{.items[0].metadata.name}")

    kubectl logs -f $POD

    echo ""
    echo "Consumer pod restarted or logs ended. Reconnecting..."
    sleep 2
done