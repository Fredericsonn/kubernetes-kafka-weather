#!/bin/bash

echo "Starting/restarting Kafka producer deployment..."

kubectl rollout restart deployment/kafka-producer

echo ""
echo "Producer logs :"
echo ""

while true; do
    POD=$(kubectl get pods -l app=kafka-producer -o jsonpath="{.items[0].metadata.name}")

    kubectl logs -f $POD

    echo ""
    echo "Producer pod restarted or logs ended. Reconnecting..."
    sleep 2
done