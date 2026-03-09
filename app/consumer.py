import json
import os
import time
from kafka import KafkaConsumer, TopicPartition

BOOTSTRAP = os.getenv("KAFKA_BOOTSTRAP_SERVERS", "kafka.default.svc.cluster.local:9092")
TOPIC = os.getenv("KAFKA_TOPIC", "temperature_measurements")

print(f"Starting consumer on topic={TOPIC}", flush=True)

consumer = None
while consumer is None:
    try:
        consumer = KafkaConsumer(
            bootstrap_servers=BOOTSTRAP,
            value_deserializer=lambda m: json.loads(m.decode("utf-8")),
            auto_offset_reset="earliest",
            enable_auto_commit=False,
        )
        print("Consumer connected", flush=True)
    except Exception as e:
        print(f"Waiting for Kafka... {e}", flush=True)
        time.sleep(3)

tp = TopicPartition(TOPIC, 0)
consumer.assign([tp])
consumer.seek_to_beginning(tp)

print("Assigned to partition 0 from earliest offset", flush=True)

for msg in consumer:
    print(
        f"Received topic={msg.topic} partition={msg.partition} "
        f"offset={msg.offset} value={msg.value}",
        flush=True,
    )
