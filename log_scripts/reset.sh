#!/bin/bash
set -e

TOPIC="temperature_measurements"
BOOTSTRAP="kafka.default.svc.cluster.local:9092"

echo "==> Resetting Kafka topic..."

echo "==> Applying producer and consumer deployments..."
kubectl apply -f ../consumer.yaml
kubectl apply -f ../producer.yaml

echo "==> Waiting a bit for Kafka..."
sleep 5

echo "==> Recreating topic '$TOPIC'..."
kubectl exec kafka-controller-0 -- \
  kafka-topics.sh \
  --bootstrap-server "$BOOTSTRAP" \
  --delete \
  --topic "$TOPIC" || true

sleep 3

kubectl exec kafka-controller-0 -- \
  kafka-topics.sh \
  --bootstrap-server "$BOOTSTRAP" \
  --create \
  --if-not-exists \
  --topic "$TOPIC" \
  --partitions 1 \
  --replication-factor 1

echo "==> Restarting consumer and producer..."
kubectl rollout restart deployment/kafka-consumer
kubectl rollout restart deployment/kafka-producer

echo ""
echo "Reset complete."
echo "Run:"
echo "  ./watch-consumer.sh"
echo "and in another terminal:"
echo "  ./send-messages.sh"