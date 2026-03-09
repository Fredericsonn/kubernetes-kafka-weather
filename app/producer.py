import json
import os
import time
import requests
from kafka import KafkaProducer

BOOTSTRAP = os.getenv("KAFKA_BOOTSTRAP_SERVERS", "kafka.default.svc.cluster.local:9092")
TOPIC = os.getenv("KAFKA_TOPIC", "temperature_measurements")

LAT = os.getenv("LAT", "48.85")   # Paris
LON = os.getenv("LON", "2.35")

WEATHER_URL = f"https://api.open-meteo.com/v1/forecast?latitude={LAT}&longitude={LON}&current_weather=true"

print(f"Starting weather producer on topic={TOPIC}", flush=True)

producer = None
while producer is None:
    try:
        producer = KafkaProducer(
            bootstrap_servers=BOOTSTRAP,
            value_serializer=lambda v: json.dumps(v).encode("utf-8"),
            acks="all",
        )
        print("Producer connected", flush=True)
    except Exception as e:
        print(f"Waiting for Kafka... {e}", flush=True)
        time.sleep(3)

msg_id = 0

while True:
    try:
        response = requests.get(WEATHER_URL, timeout=5)
        data = response.json()

        temp = data["current_weather"]["temperature"]

        msg = {
            "id": msg_id,
            "temperature": temp,
            "unit": "C",
            "timestamp": int(time.time())
        }

        future = producer.send(TOPIC, msg)
        record_metadata = future.get(timeout=10)

        print(
            f"Delivered to topic={record_metadata.topic} "
            f"partition={record_metadata.partition} offset={record_metadata.offset} "
            f"value={msg}",
            flush=True,
        )

        msg_id += 1

    except Exception as e:
        print(f"Error sending message: {e}", flush=True)

    time.sleep(5)
