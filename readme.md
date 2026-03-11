# Kafka Kubernetes Weather Demo

This project demonstrates a simple Kafka streaming pipeline running on Kubernetes.

A Python producer fetches the current temperature from a public weather API every 5 seconds and sends it to a Kafka topic (temperature_measurements).
A Python consumer listens to that topic and prints the incoming messages.

The system runs inside a single-node Kubernetes cluster (kind) with Kafka deployed via Helm.

# How to run the project :

From the project root:

chmod +x setup/*.sh log_scripts/*.sh

# then 
./setup/bootstrap-all.sh

# Reset the demo state (cleans the topic):

../log_scripts/reset.sh

# Watch the consumer:

../log_scripts/watch-consumer.sh

# Watch the producer:

../log_scripts/watch-producer.sh

You should see temperature messages arriving every 5 seconds.
